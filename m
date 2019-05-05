From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warn on deprecated /var/run in shell paths
Date: Sun, 05 May 2019 20:50:16 +0000
Message-ID: <60996.c489462226@nixpkgs.nixlore.dev>
In-Reply-To: <60996@nixpkgs.nixlore.dev>
References: <60996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60996#issuecomment-489462226
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that ssh seems not to be impacted, throwing an error seems a bit overkill. I turned it into a warning, but kept the evaluation failing. If we prefer not to fail, we just need to flip the boolean.

BTW, we definitely need a mailing list for changes like this. Like Arch does.
