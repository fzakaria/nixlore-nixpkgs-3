From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grandorgue: init at 0.3.1-r2333
Date: Thu, 06 Feb 2020 17:00:31 +0000
Message-ID: <76824.c583004932@nixpkgs.nixlore.dev>
In-Reply-To: <76824@nixpkgs.nixlore.dev>
References: <76824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76824#issuecomment-583004932
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an answer to the RtMidi error at https://sourceforge.net/p/ourorgan/discussion/962124/thread/9875b915/: it should not occur if the user is a member of the `audio` group. However, the program works even with the error. So, I think this package should be fine :)
