From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx NixOS module: generated configuration has many superfluous newlines
Date: Fri, 16 Nov 2018 20:05:51 +0000
Message-ID: <34377.c439511440@nixpkgs.nixlore.dev>
In-Reply-To: <34377@nixpkgs.nixlore.dev>
References: <34377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34377#issuecomment-439511440
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allternatively we could use https://github.com/vasilevich/nginxbeautifier if needing minimal nodejs at build-time isn't a problem.

EDIT: Also found https://github.com/1connect/nginx-config-formatter, which is written in python.
