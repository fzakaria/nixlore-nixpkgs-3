From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9 -> 1.14.0
Date: Sun, 30 Jun 2019 16:16:25 +0000
Message-ID: <63208.c507048705@nixpkgs.nixlore.dev>
In-Reply-To: <63208@nixpkgs.nixlore.dev>
References: <63208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63208#issuecomment-507048705
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this to 1.14.0 final. @timokau that seems to have some good changes. Using system libraries might help a lot with our dynamic linking problems! Any ideas about how to do the multiple build outputs if this is built for multiple python versions?
