From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix 64-bit Wine builds
Date: Tue, 12 Apr 2016 16:26:51 +0000
Message-ID: <14632.c208991489@nixpkgs.nixlore.dev>
In-Reply-To: <14632@nixpkgs.nixlore.dev>
References: <14632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14632#issuecomment-208991489
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wine64` built fine, but `wineWow` obviously wants to build a special GCC for itself, which would take a while... I suppose we don't want to build this GCC on Hydra (we don't build WOW version there anyway) so I'll hide it.
