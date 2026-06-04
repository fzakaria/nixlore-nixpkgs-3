From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/activation: use nixos-init during activation to deduplicate logic
Date: Thu, 04 Jun 2026 11:52:45 +0000
Message-ID: <527922.c4621875827@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922#issuecomment-4621875827
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260604115245.z-10kqzIWHrkwkVqDm_Iweay4aGZRuUMpXv6nVIl8U0@z>

Why don't we make bootspec a part of these other systems (e.g. containers)? I don't see a reason to introduce this separate nixos-init.json
