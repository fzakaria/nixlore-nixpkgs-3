From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rebuild fails with whitespace in attribute
Date: Fri, 05 May 2017 20:22:49 +0000
Message-ID: <25516.c299566557@nixpkgs.nixlore.dev>
In-Reply-To: <25516@nixpkgs.nixlore.dev>
References: <25516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25516#issuecomment-299566557
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for this special case:

Use "public" and "writable" instead of "guest ok" and "read only".

To have a sane solution here we might get the doc to display the quotes somehow.
