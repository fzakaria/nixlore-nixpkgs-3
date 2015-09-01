From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `inotifyTools` to `inotify-tools`
Date: Tue, 01 Sep 2015 08:25:15 +0000
Message-ID: <9456.c136634658@nixpkgs.nixlore.dev>
In-Reply-To: <9456@nixpkgs.nixlore.dev>
References: <9456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9456#issuecomment-136634658
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm commenting here since I just saw those warning messages in my shell.

```
trace: Warning: using a deprecated attribute 'clangAnalyzer'. CamelCase and under_scores are replaced by dashed-names to match the nix-env names better.
trace: Warning: using a deprecated attribute 'cool-old-term'
```

From a user perspective, I have no clue what to do to deal with those messages/packages:
- Should I reinstall the package manually?
- Will nix take care of everything by itself now or in the future?
- If I should manually change the package, how do I find the new package name? (for example in the case of 'cool-old-term', there is no info on why it is deprecated, and what is its new name)
-  And if I have to reinstall should I remove the old one?

I think there should be some kind of direction in this message, either pointing to an how-to URL, or even giving command to copy/paste to fix the issue.

And by the way, I **actually** have no clue of what would be the clean way to switch to the new package name ^^
