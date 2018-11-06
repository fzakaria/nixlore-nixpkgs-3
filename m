From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Tue, 06 Nov 2018 16:37:02 +0000
Message-ID: <49769.c436319560@nixpkgs.nixlore.dev>
In-Reply-To: <49769@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#issuecomment-436319560
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually. If it actually changes the resulting `name` it will cause rebuilds though. If the package is high enough in the dpendency tree, that should go to staging. So if ofBorg reports excessive (>100) rebuilds, rebase on staging.
