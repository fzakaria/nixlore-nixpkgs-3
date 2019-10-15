From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: enable polkit_agent
Date: Tue, 15 Oct 2019 06:04:27 +0000
Message-ID: <71163.c542051944@nixpkgs.nixlore.dev>
In-Reply-To: <71163@nixpkgs.nixlore.dev>
References: <71163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71163#issuecomment-542051944
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the closure size effect on packages depending on libnm? Polkit depends on mozjs, doesn't it?

I believe we already have polkit in buildInputs.
