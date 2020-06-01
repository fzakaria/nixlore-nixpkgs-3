From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Mon, 01 Jun 2020 20:00:22 +0000
Message-ID: <85550.c637071906@nixpkgs.nixlore.dev>
In-Reply-To: <85550@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#issuecomment-637071906
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now:

 * rewritten the module to the style described in RFC42
 * made spotify support optional (it relies on the non-free libspotify)
 * added a test that tries to start the service and checks whether something is reachable on the port

Unfortunately checks are failing in the pipeline. Can someone help me understand what it is that fails?
