From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: Honour services.openssh.authorizedKeysFiles
Date: Tue, 24 Nov 2020 01:41:54 +0000
Message-ID: <81661.c732532008@nixpkgs.nixlore.dev>
In-Reply-To: <81661@nixpkgs.nixlore.dev>
References: <81661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81661#issuecomment-732532008
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I don't think the segfaulting tests are super important to fix. It was a while ago since I looked at this but iirc I concluded that it was an upstream bug in sudo and had nothing to do with the PAM module, and it was absolutely unrelated to anything this PR touches.
