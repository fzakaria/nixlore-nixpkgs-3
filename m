From: "wjlroe" <wjlroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Logstash 1.4.2
Date: Mon, 21 Jul 2014 15:42:11 +0000
Message-ID: <3323.c49622751@nixpkgs.nixlore.dev>
In-Reply-To: <3323@nixpkgs.nixlore.dev>
References: <3323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3323#issuecomment-49622751
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, tested and fixed. I can build nodes (using NixOps) with this definition and run Logstash. I've checked the `systemctl status logstash.service` and used the web UI (Kibana) and it's all working.
