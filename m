From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellWithDicts: create derivation with aspell and selected dictionaries
Date: Fri, 16 Jun 2017 11:45:26 +0000
Message-ID: <26622.c309005292@nixpkgs.nixlore.dev>
In-Reply-To: <26622@nixpkgs.nixlore.dev>
References: <26622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26622#issuecomment-309005292
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Composition always increases space usage. The example derivation is 4 MB. We may choose to create only symbolic links for the dictionaries and then wrappers for the executables.
