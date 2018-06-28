From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Thu, 28 Jun 2018 19:25:23 +0000
Message-ID: <42735.c401145811@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-401145811
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji It is completely unrelated to PR. It is because envoy brings its own `get_workspace_status` script (in its repo) and that obviously is not patched when bazel is built... my mistake
