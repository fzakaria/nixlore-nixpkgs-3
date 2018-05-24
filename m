From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog 5: fails to parse newer iostat output
Date: Thu, 24 May 2018 10:02:43 +0000
Message-ID: <40103.c391659813@nixpkgs.nixlore.dev>
In-Reply-To: <40103@nixpkgs.nixlore.dev>
References: <40103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40103#issuecomment-391659813
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a fix for this issue (with backporting in mind), is it preferable to keep the current version of the agent while applying the workaround or should the version be bumped to a newer one that includes the fix?

The location of default config files seems to have changed in the dist that newer agent versions assemble, so an update may involve a little bit of work other than just bumping the source.
