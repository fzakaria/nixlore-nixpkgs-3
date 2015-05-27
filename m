From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitolite-shell: No such file or directory
Date: Wed, 27 May 2015 18:55:10 +0000
Message-ID: <8020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8020
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have this Problem:

```
$ git push gitolite --all #in one of my repos, gitolite runs locally, too.
Enter passphrase for key '/home/m/.ssh/id_rsa': 
bash: /nix/store/64a6vzvzq50z288v4m40kyy7xczmhq5p-gitolite-3.6.2/bin/gitolite-shell: No such file or directory
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

Which seems to be quite critical to me, as I did not rebuild the system or anything (as I cannot atm due to dependency build errors somewhere). I also don't know whether this issue here is already fixed by #7755 because of this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8020
