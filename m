From: "winterdeaf" <winterdeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] virtualbox: 6.0.14 -> 6.1.4
Date: Thu, 09 Apr 2020 12:45:18 +0000
Message-ID: <82693.c611507718@nixpkgs.nixlore.dev>
In-Reply-To: <82693@nixpkgs.nixlore.dev>
References: <82693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82693#issuecomment-611507718
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndrewMorsillo you are right, it appears to be an upstream bug: [https://www.virtualbox.org/ticket/19336](https://www.virtualbox.org/ticket/19336). A mitigation is to use the the old guest additions -- they still work fine with the current VBox.

I'll put this on hold until VBox 6.1.5 is released, the problem is solved in the current nightly builds.
