From: "pingiun" <pingiun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove types.string
Date: Thu, 24 Oct 2019 16:38:52 +0000
Message-ID: <16750.c546002158@nixpkgs.nixlore.dev>
In-Reply-To: <16750@nixpkgs.nixlore.dev>
References: <16750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16750#issuecomment-546002158
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. and 2. have been done in 03391cd336b128a1639c648baf0f6c1a1271e0d2 (https://github.com/NixOS/nixpkgs/pull/66346)

Checking right now in master gives 0 usages. The deprecation text does not say that the type will be removed in the next NixOS release, should that be added?
