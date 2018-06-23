From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix where Vulkan validation layer JSON files are placed by the nixpkgs install phase
Date: Sat, 23 Jun 2018 21:05:27 +0000
Message-ID: <38316.c399710630@nixpkgs.nixlore.dev>
In-Reply-To: <38316@nixpkgs.nixlore.dev>
References: <38316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38316#issuecomment-399710630
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the suggested changes.  Rebased onto staging, and added the creation of a /share symlink to /etc.  I also removed a redundant mkdir of $out/lib.
