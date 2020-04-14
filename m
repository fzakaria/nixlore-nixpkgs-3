From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish shell (3.0.2) unable to find $pager for built-ins
Date: Tue, 14 Apr 2020 14:14:40 +0000
Message-ID: <85158.c613468235@nixpkgs.nixlore.dev>
In-Reply-To: <85158@nixpkgs.nixlore.dev>
References: <85158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85158#issuecomment-613468235
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually another approach/workaround might be to set:
`` environment.variables = {
LESS = "-R";
PAGER = "less";
} ``
