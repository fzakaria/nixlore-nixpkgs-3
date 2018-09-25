From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Tue, 25 Sep 2018 01:37:59 +0000
Message-ID: <45574.c424178766@nixpkgs.nixlore.dev>
In-Reply-To: <45574@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#issuecomment-424178766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45574&attempt_id=97cb35d0-ab1a-46d2-9df1-47a93557cc7d)

Attempted: gitlab-workhorse, gitlab-shell, gitaly

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab

Partial log (click to expand)
```
copying path '/nix/store/qvl1h4ji9rn6fzrj8gwxbckyqvbb3cx8-ruby2.5.1-tzinfo-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4scpk844y6sjf5jpwsi50q25jhy3g0jv-signet-0.8.1.gem' from 'https://cache.nixos.org'...
copying path '/nix/store/3ma8rzx01fppv76nwr1abr92ir9w1lny-ruby2.5.1-activesupport-5.0.6' from 'https://cache.nixos.org'...
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
copying path '/nix/store/myqi11yf1mv6ygsvwqqc8j3l40r25dij-ruby2.5.1-rubocop-gitlab-security-0.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dlfq8xjwsca0y59xlidn6q76jikb2ywc-ruby2.5.1-rubocop-rspec-1.17.0' from 'https://cache.nixos.org'...
building '/nix/store/hd1wnwhsf01n5f1ysszcbdqz82hnd1f8-escape_utils-1.2.1.gem.drv'...
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
error (ignored): unable to fork: Resource temporarily unavailable
error: unable to fork: Resource temporarily unavailable
```
