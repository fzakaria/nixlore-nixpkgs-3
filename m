From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Wed, 30 Dec 2026 16:51:16 +0000
Message-ID: <576743.r6563501399@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#pullrequestreview-6563501399
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230165116.V47s--RDKoQp8-aalnXbtTp1ZmzIDAzyskmWDQaUSxM@z>

Changes requested.

This won't work. You need to move the Helix changes into a separate commit. Besides, I don’t understand why you have to tinker with the Helix package just to get it running with Mitos. In nixpkgs, a clean git history is mandatory
