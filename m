From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Mon, 29 Apr 2019 19:01:27 +0000
Message-ID: <60417.c487702929@nixpkgs.nixlore.dev>
In-Reply-To: <60417@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#issuecomment-487702929
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably `wrapProgram` to wrap the program and ensure `tshark` in on PATH?  Don't have doc links handy but it's very common so you'll find no shortage of examples :3.
