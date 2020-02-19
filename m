From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice doesn't come with the en-us dictionary
Date: Wed, 19 Feb 2020 12:23:05 +0000
Message-ID: <26234.c588197810@nixpkgs.nixlore.dev>
In-Reply-To: <26234@nixpkgs.nixlore.dev>
References: <26234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26234#issuecomment-588197810
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that LibreOffice has been updated in master (#80375) but Hydra hasn't built it yet (because it's busy with 20.03?) so you're building it from source.
