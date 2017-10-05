From: "janvorli" <janvorli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix CoreCLR
Date: Thu, 05 Oct 2017 18:06:03 +0000
Message-ID: <25498.c334545875@nixpkgs.nixlore.dev>
In-Reply-To: <25498@nixpkgs.nixlore.dev>
References: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498#issuecomment-334545875
X-GitHub-Login: janvorli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero this is strange, the mechanism in pal.h / palinternal.h with #define div_t DUMMY_div_t / #undef is supposed to prevent this kind of issue from happening. 
You have mentioned 2.0.0 - does it mean you have checked out sources at release/2.0.0 branch?
