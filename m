From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bluetooth` command in tlp package fails due to wrapper?
Date: Mon, 23 May 2016 04:40:37 +0000
Message-ID: <15631.c220886099@nixpkgs.nixlore.dev>
In-Reply-To: <15631@nixpkgs.nixlore.dev>
References: <15631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15631#issuecomment-220886099
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, the drawback is that the binary is now located in a different directory (not /bin). It may or may not affect the functionality of the program. I think it affects (breaks) _some_ programs though. That's why it isn't the default wrapper behaviour.

Try it!
