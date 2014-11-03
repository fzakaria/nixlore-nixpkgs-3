From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost 1.55: Add Boost.MPI (optional)
Date: Mon, 03 Nov 2014 20:53:27 +0000
Message-ID: <4800.c61546564@nixpkgs.nixlore.dev>
In-Reply-To: <4800@nixpkgs.nixlore.dev>
References: <4800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4800#issuecomment-61546564
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aherrmann I think the new preference for enablement of dependencies is to simply check whether they are null or not. In order to have them disabled in the default package, simply override it in callPackage by setting `mpi = null`.
