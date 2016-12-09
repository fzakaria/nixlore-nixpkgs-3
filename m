From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk3 has a runtime dependency on glib.dev
Date: Fri, 09 Dec 2016 17:35:59 +0000
Message-ID: <21022.c266073416@nixpkgs.nixlore.dev>
In-Reply-To: <21022@nixpkgs.nixlore.dev>
References: <21022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21022#issuecomment-266073416
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ATM it's not clear to me how/why that string gets in. It might be `__FILE__` again, like in #15931.
