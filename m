From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] hackagePackages.neuron: Fix build
Date: Fri, 08 May 2020 15:45:40 +0000
Message-ID: <87206.c625878989@nixpkgs.nixlore.dev>
In-Reply-To: <87206@nixpkgs.nixlore.dev>
References: <87206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87206#issuecomment-625878989
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is basically working now. Of course before we merge it we need a new neuron and rib release with my PR https://github.com/srid/neuron/pull/164 merged.

Then I can remove all the manual overrides I have done here.
