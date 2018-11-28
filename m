From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Wed, 28 Nov 2018 22:57:28 +0000
Message-ID: <51072.c442637628@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-442637628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=6c948f7d-7a91-42dd-b85f-452f9041677c)

Attempted: gitaly, gitlab, gitlab-runner, gitlab-shell, gitlab-workhorse

Partial log (click to expand)
```
checking for references to /build in /nix/store/nylqihw9hvxa6az3bkmgsq5570bwpbp1-gitlab-11.5.0...
cannot link '/nix/store/.links/0c5dglrfz1ndrzp87jk0cw886l1i1cqppp0wm6f19n1hkk3k86d8' to '/nix/store/nylqihw9hvxa6az3bkmgsq5570bwpbp1-gitlab-11.5.0/share/gitlab/lib/gitlab/project_transfer.rb': No space left on device
cannot link '/nix/store/.links/01isxgznhyjm6qr176wqg02jrr1mbhndjm28h0qzwr7axzffqrir' to '/nix/store/nylqihw9hvxa6az3bkmgsq5570bwpbp1-gitlab-11.5.0/share/gitlab/public/assets/webpack/16.ceb75ea8.chunk.js.map.gz': No space left on device
cannot link '/nix/store/.links/1z24p455a9018158y6rk0k25sapvk4g29mh4fdz5c4wzz7dwfp00' to '/nix/store/nylqihw9hvxa6az3bkmgsq5570bwpbp1-gitlab-11.5.0/share/gitlab/spec/javascripts/vue_shared/components/stacked_progress_bar_spec.js': No space left on device
cannot link '/nix/store/.links/003m2q9yqqqxvqka9035rl3rv60fz7h5p142gz6c0knrg19askyp' to '/nix/store/nylqihw9hvxa6az3bkmgsq5570bwpbp1-gitlab-11.5.0/share/gitlab/doc/user/project/integrations/img/jira_service_page.png': No space left on device
/nix/store/6hpw47iv6rd1nyl7liz34mzmvlmjxsn3-gitaly-0.129.0-bin
/nix/store/nylqihw9hvxa6az3bkmgsq5570bwpbp1-gitlab-11.5.0
/nix/store/k300hr1g9xhzndrra3r4hkzhk2b85r8g-gitlab-runner-11.5.0-bin
/nix/store/v7i0a785vaa142amv16nqk635g87g7ar-gitlab-shell-8.4.1
/nix/store/28g0fi3774ni58b8973brmqk2vbw2y7c-gitlab-workhorse-7.1.0
```
