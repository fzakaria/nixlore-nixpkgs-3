From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy: Create a mopidyPackages set
Date: Sun, 15 Mar 2020 13:13:18 +0000
Message-ID: <82651.c599208821@nixpkgs.nixlore.dev>
In-Reply-To: <82651@nixpkgs.nixlore.dev>
References: <82651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82651#issuecomment-599208821
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think creating a new scope with plugins is better than extending the Python packages set with plugins (like I did for octoprint). What is still needed however is a way to create a composition (`mypackage.withPlugins`).
