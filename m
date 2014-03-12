From: "crackleware" <crackleware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update VirtualBox (and implicitly VirtualBox Guest Additions) to 4.3.6 a...
Date: Wed, 12 Mar 2014 17:56:27 +0000
Message-ID: <1637.c37441483@nixpkgs.nixlore.dev>
In-Reply-To: <1637@nixpkgs.nixlore.dev>
References: <1637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1637#issuecomment-37441483
X-GitHub-Login: crackleware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For VirtualBox 4.3.8 I changed "--sataportcount" to "--portcount" and VM was created successfully but it couldn't boot. Then I added "--longmode on" and it booted and nixops deploy command completed successfully.  http://sprunge.us/aVhi
