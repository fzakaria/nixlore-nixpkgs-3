From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renderdoc: init at version 0.34pre
Date: Sat, 11 Mar 2017 23:14:20 +0000
Message-ID: <23769.c285907948@nixpkgs.nixlore.dev>
In-Reply-To: <23769@nixpkgs.nixlore.dev>
References: <23769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23769#issuecomment-285907948
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting this together! One question: Is vulkan-loader needed for renderdoc to debug vulkan use? If so, presumably it needs to actually be referenced somehow in the package (added to the rpath after unused paths are deleted?). If not, it should be removed from the package's arguments.
