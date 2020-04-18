From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Sat, 18 Apr 2020 15:23:47 +0000
Message-ID: <83474.c615889153@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-615889153
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, the parts I'm most interested in backporting are the non-acme-dns commits which simply clean up and improve the test; otherwise, any changes to the test will have to be backported across a bunch of conflicting changes for the whole 20.03 release cycle.
