From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package datadog-process-agent
Date: Fri, 14 Sep 2018 10:15:33 +0000
Message-ID: <46520.c421308133@nixpkgs.nixlore.dev>
In-Reply-To: <46520@nixpkgs.nixlore.dev>
References: <46520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46520#issuecomment-421308133
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar / @rvl Is the `process` module supposed to work (not Live Process Monitoring)?

I.e. configuration that ends up in `process.d/conf.yaml`?

I get "No module process" from `agent status`.
