From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.bash.enableCompletion = true; causes have: command not found on bash prompt
Date: Sat, 02 Jan 2016 02:08:29 +0000
Message-ID: <12080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12080
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like the have function isn't accessible to me when I enable bashcompletion on 15.09 on amd4.  any ideas as to the cause?  Disabling bash.enableCompletion makes the have issue go away.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12080
