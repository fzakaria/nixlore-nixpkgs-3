From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flower: init at 0.9.3
Date: Wed, 05 Feb 2020 21:27:00 +0000
Message-ID: <79279.c582620653@nixpkgs.nixlore.dev>
In-Reply-To: <79279@nixpkgs.nixlore.dev>
References: <79279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79279#issuecomment-582620653
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, note not every package needs to be in Nixpkgs. The purpose of Nixpkgs is to have packages that are likely to be used by a portion of our userbase. Python packages are relatively time-consuming to maintain in Nixpkgs, so think about whether it makes sense to include them in Nixpkgs, or whether you can keep the expressions elsewhere.
