From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bluetooth` command in tlp package fails due to wrapper?
Date: Sun, 22 May 2016 21:15:43 +0000
Message-ID: <15631.c220856911@nixpkgs.nixlore.dev>
In-Reply-To: <15631@nixpkgs.nixlore.dev>
References: <15631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15631#issuecomment-220856911
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run it with strace and you'll see argv0.
