From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: Add module.
Date: Sun, 11 Sep 2016 21:49:07 +0000
Message-ID: <18515.c246206979@nixpkgs.nixlore.dev>
In-Reply-To: <18515@nixpkgs.nixlore.dev>
References: <18515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18515#issuecomment-246206979
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh Thanks for the update.

Do you have an opinion on putting the exporters into `services.prometheus` somehow? I think `services.prometheus.nodeExporter` or `services.prometheus.exporters.node` would make sense. What do you think?
