From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: clean up old versions of packages
Date: Tue, 02 May 2017 07:34:03 +0000
Message-ID: <25375.c298528061@nixpkgs.nixlore.dev>
In-Reply-To: <25375@nixpkgs.nixlore.dev>
References: <25375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25375#issuecomment-298528061
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c django packages should always depend on `django`, not on a specific version. When one then wants to use the packages with a specific version of django they can override the `django` attribute
