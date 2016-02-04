From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws_shell: init at 0.1.0
Date: Thu, 04 Feb 2016 19:00:19 +0000
Message-ID: <12824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12824
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently depends on a specific prompt_toolkit package (which is not the
latest), so that is also pinned here.
Would there be a better way to use prompt_toolkit in this case? Assuming versions after 0.52 work, is it appropriate to change setup.py to `>=0.52` from https://github.com/awslabs/aws-shell/blob/1c9cd633a6763796a4c77ffda17345fb44812afc/setup.py#L10

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12824
base-commit: 7fcce2a9f09f45de51be85da7c62b109af95d753
