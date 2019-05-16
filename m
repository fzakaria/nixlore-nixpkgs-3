From: "paulrbr-fl" <paulrbr-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support Bundler 2.0 gemfile names 'gems.rb' and 'gems.locked'
Date: Thu, 16 May 2019 12:23:49 +0000
Message-ID: <61590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61590
X-GitHub-Login: paulrbr-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since Bundler 1.6 (Ruby), and will be enforced starting with Bundler 2.x, the `Gemfile` and `Gemfile.lock` can been named `gems.rb` and `gems.lock` respectively.

## What needs to be done

Allow both filenames to work with `bundlerEnv` function

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61590
