From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teach `fetchPypi` to fetch zips
Date: Thu, 15 Jun 2017 17:02:11 +0000
Message-ID: <26577.c308804463@nixpkgs.nixlore.dev>
In-Reply-To: <26577@nixpkgs.nixlore.dev>
References: <26577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26577#issuecomment-308804463
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The parameter cannot be made explicit because its not valid in case of wheels. The function `fetchPypi` should be documented in the manual and briefly in the code as well.
