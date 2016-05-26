From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox couldn't start after update from 3.12.6 -> 3.20.1
Date: Thu, 26 May 2016 12:04:05 +0000
Message-ID: <15703.c221852402@nixpkgs.nixlore.dev>
In-Reply-To: <15703@nixpkgs.nixlore.dev>
References: <15703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15703#issuecomment-221852402
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sounds like an outdated PyQT5, from the error message. I'll see whether we can't provide a more recent version in stable channel. Push comes to shove, we'll have to deactivate dropbox in stable :(

Unfortunately, Dropbox doesn't think it's necessary any more, to provide changelogs along with their releases.
