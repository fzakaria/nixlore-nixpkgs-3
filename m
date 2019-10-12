From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable default go module proxy
Date: Sat, 12 Oct 2019 21:01:58 +0000
Message-ID: <71049.c541361193@nixpkgs.nixlore.dev>
In-Reply-To: <71049@nixpkgs.nixlore.dev>
References: <71049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71049#issuecomment-541361193
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c00w I'm getting different hashes on https://github.com/NixOS/nixpkgs/pull/71037, and https://github.com/NixOS/nixpkgs/pull/71037/

tflint, for instance:

| platform             | sha256                                               |
|----------------------|------------------------------------------------------|
| locally darwin/NixOS (no sandbox) | 0dx0yh6y2hrqzz8bbcsk9jb0wwiraq12labzd42hybxkwayp96sb |
| ofborg aarch64       | [13yqa076mq0nhavh3lyq4p51lygxlfmlfs18lzapr9zpakgxkzs2](https://github.com/NixOS/nixpkgs/pull/71035/checks?check_run_id=257672735) |
| ofborg x86_64        | [16dm6g7maclrb8hmn7bk4l5g0w7xzylx4fss550xsd5x2ql1kc3k](https://github.com/NixOS/nixpkgs/pull/71035/checks?check_run_id=257734693) |
