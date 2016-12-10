From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] planner: making Gantt and Resource Usage views usable
Date: Sat, 10 Dec 2016 04:11:53 +0000
Message-ID: <21012.c266177627@nixpkgs.nixlore.dev>
In-Reply-To: <21012@nixpkgs.nixlore.dev>
References: <21012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21012#issuecomment-266177627
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah! Just noticed that just changing `line_width` from 0 to 1 solves the problem too:
perhaps somewhere there is devision by zero or something, while the 0 is probably used to mean a default.
