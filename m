From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typeguard: init at 2.3.1
Date: Fri, 21 Apr 2017 06:30:23 +0000
Message-ID: <25040.c296091118@nixpkgs.nixlore.dev>
In-Reply-To: <25040@nixpkgs.nixlore.dev>
References: <25040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25040#issuecomment-296091118
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I noticed it as well. It seems like they're not using the weak references correctly. I suppose upstream already knows about this?
