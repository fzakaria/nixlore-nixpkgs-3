From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: fix output and cmake
Date: Mon, 06 Jan 2020 14:43:57 +0000
Message-ID: <76937.c571163625@nixpkgs.nixlore.dev>
In-Reply-To: <76937@nixpkgs.nixlore.dev>
References: <76937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76937#issuecomment-571163625
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was building before but I messed up the correct installation paths for the cmake files, this is fixed now I also added a patch for a pr that i opened upstream(https://github.com/precice/precice/pull/605 ) because other wise the cmake files include paths that are not avaliable in nixos and it will fail when including the lib
