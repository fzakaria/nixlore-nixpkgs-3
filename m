From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Wed, 14 Apr 2021 06:31:55 +0000
Message-ID: <76233.c819265960@nixpkgs.nixlore.dev>
In-Reply-To: <76233@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#issuecomment-819265960
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ScanCode has its [LicenseDB public (now)](https://scancode-licensedb.aboutcode.org), and it groups its many many licenses into [categories](https://scancode-licensedb.aboutcode.org/help.html#license-categories).

The categories may be not be fine-grained enough for your desired use case, but a great starting point. When it comes to custom licenses such as the NVIDIA one, you will inevitably need to read through them for now though.

Having (capable) humans go through long pieces of legal text, agree(!) on their interpretations, find a coherent, yet short (preferably human and machine-readable) way to parse the (at least most important) rights and obligations from licenses, is not an easy task. It has been tried before, and as you can see, none have been a full success so far.

That being said, even _if_ you would get such a list, it would come with a big fat disclaimer saying that this is (and can) not (be) legal advice, it is just for informational purposes, you should talk to your own lawyer(s) etc. etc.
