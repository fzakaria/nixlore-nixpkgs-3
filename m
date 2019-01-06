From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Un-remove some test data
Date: Sun, 06 Jan 2019 08:02:34 +0000
Message-ID: <53479.c451723169@nixpkgs.nixlore.dev>
In-Reply-To: <53479@nixpkgs.nixlore.dev>
References: <53479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53479#issuecomment-451723169
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no, all that it needs is a `*pem` file. I don't think we should include that. Just disable the test or provide an alternative `*pem` file.
