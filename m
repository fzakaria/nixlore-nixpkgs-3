From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.rider: crash at startup with version 2020.1
Date: Wed, 06 May 2020 13:46:35 +0000
Message-ID: <86657.c624659382@nixpkgs.nixlore.dev>
In-Reply-To: <86657@nixpkgs.nixlore.dev>
References: <86657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86657#issuecomment-624659382
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving more context to this issue: https://youtrack.jetbrains.com/issue/RIDER-35932 

It seems there is an issue while loading dotnet environement at boot. Unfortunatly, the PR that is supposedly fixing this (https://github.com/NixOS/nixpkgs/pull/86227) is not fixing it (same issue).
