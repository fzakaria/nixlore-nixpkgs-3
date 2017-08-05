From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: restore bridge slaves
Date: Sat, 05 Aug 2017 11:23:12 +0000
Message-ID: <26765.c320438303@nixpkgs.nixlore.dev>
In-Reply-To: <26765@nixpkgs.nixlore.dev>
References: <26765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26765#issuecomment-320438303
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Because we use it but it is not a general solution for NixOS. It is a bad approach because you can't remove interfaces from bridges using the config and a rebuilt. They would be added again after the reload.
