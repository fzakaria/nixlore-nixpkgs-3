From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.4.1 -> 2.4.2
Date: Fri, 15 Sep 2017 12:06:46 +0000
Message-ID: <29417.c329763179@nixpkgs.nixlore.dev>
In-Reply-To: <29417@nixpkgs.nixlore.dev>
References: <29417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29417#issuecomment-329763179
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a side note, I think we should just export major_minor to the top-level. If people start depending on major_minor_tiny their code is going to break unnecessarily.
