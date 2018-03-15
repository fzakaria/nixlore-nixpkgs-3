From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoc-full depends on Java
Date: Thu, 15 Mar 2018 09:01:08 +0000
Message-ID: <37045.c373305958@nixpkgs.nixlore.dev>
In-Reply-To: <37045@nixpkgs.nixlore.dev>
References: <37045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37045#issuecomment-373305958
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making new granular options is fine, but I think enableStandardFeatures should still include java. (Or else the option is dishonest.)

Alternatively, can we switch to openjdk (assuming that works on aarch64)?
