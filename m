From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pthread-w32: undefined variable 'hostPlatform'
Date: Wed, 09 May 2018 10:44:03 +0000
Message-ID: <40207.c387698992@nixpkgs.nixlore.dev>
In-Reply-To: <40207@nixpkgs.nixlore.dev>
References: <40207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40207#issuecomment-387698992
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I'm sorry to bother you but it looks like you (accidentally?) renamed the `mingw_headers` parameter to `mingw_header` for the buildInputs, which makes that complain too
