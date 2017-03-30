From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parity: init at 1.6.5
Date: Thu, 30 Mar 2017 12:32:21 +0000
Message-ID: <24396.c290396494@nixpkgs.nixlore.dev>
In-Reply-To: <24396@nixpkgs.nixlore.dev>
References: <24396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24396#issuecomment-290396494
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis fails with hash mismatch error:
> output path ‘/nix/store/3z1pasqk0hg8nc7q1f6cvjarzdpb881c-parity-1.6.4-fetch’ has r:sha256 hash ‘0msgarfvbd0bk7axxwnydqzcfsb8q0ng4y73w3132mn0vl9hv3kx’ when ‘001765dqvrjb07vj3sh3r8lqwmgkbkkcp86n713l8qxa7qnsjddj’ was expected
