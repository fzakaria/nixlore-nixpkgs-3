From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Mon, 25 Jul 2016 16:14:26 +0000
Message-ID: <15862.c235001926@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-235001926
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made all "recommended" settings optional and opt-in (except for `client_max_body_size`, changed from `1m` to `10m`, I can remove that if desired).

Has anyone got any problems, comments, remarks, wishes etc.?

Otherwise I'd propose merging this in 1-2 weeks?
