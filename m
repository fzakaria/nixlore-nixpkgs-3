From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: Add module.
Date: Sun, 11 Sep 2016 21:53:37 +0000
Message-ID: <18515.c246207212@nixpkgs.nixlore.dev>
In-Reply-To: <18515@nixpkgs.nixlore.dev>
References: <18515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18515#issuecomment-246207212
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a good idea!

To clarify, I would change to:

```
cfg = config.services.prometheus.nodeExporter;
```

(or the other)?

What would you call the systemd service with that change?
