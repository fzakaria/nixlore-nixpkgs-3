From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can one control the encoding used by writeText ?
Date: Tue, 08 May 2018 11:04:24 +0000
Message-ID: <39847.c387366722@nixpkgs.nixlore.dev>
In-Reply-To: <39847@nixpkgs.nixlore.dev>
References: <39847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39847#issuecomment-387366722
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well did you put any non-ASCII characters there ?

is that relevant ? I would like it to always be in Unicode since as you say it's a superset of ASCII. The initial reason is because the ASCII charset seems to confuse alot's configobj parser https://github.com/pazz/alot/issues/1238 (I find it hard to believe but that's my best bet here).
