From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bluetooth` command in tlp package fails due to wrapper?
Date: Sun, 22 May 2016 21:34:06 +0000
Message-ID: <15631.c220857826@nixpkgs.nixlore.dev>
In-Reply-To: <15631@nixpkgs.nixlore.dev>
References: <15631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15631#issuecomment-220857826
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, I just came back after some further investigation to note that it's probably expected behavior of `exec -a arg0 file` when `file` is a shell script
