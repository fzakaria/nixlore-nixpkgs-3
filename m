From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP]: PostgreSQL declarative databases
Date: Tue, 17 Dec 2019 08:36:12 +0000
Message-ID: <72365.c566439615@nixpkgs.nixlore.dev>
In-Reply-To: <72365@nixpkgs.nixlore.dev>
References: <72365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72365#issuecomment-566439615
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same idea and I think it's valid for users and extensions, but I would never delete databases containing user data. You can only go wrong there imo.
We also don't delete directories containing service data when the service is removed but leave this to the user, for good reason I would think.
