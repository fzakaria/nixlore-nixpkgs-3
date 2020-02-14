From: "btlvr" <btlvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyplot not working in ipython
Date: Fri, 14 Feb 2020 23:45:28 +0000
Message-ID: <80147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80147
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using NixOS 19.09, and I'm unable to use pyplot from within `ipython`. It works in a normal Python interpreter. 

```
λ python3.7
Python 3.7.5 (default, Oct 14 2019, 23:08:55) 
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import matplotlib.pyplot as plt
>>> quit()
λ 
```



```
λ ipython3
Python 3.7.5 (default, Oct 14 2019, 23:08:55) 
Type 'copyright', 'credits' or 'license' for more information
IPython 7.6.1 -- An enhanced Interactive Python. Type '?' for help.

In [1]: import matplotlib.pyplot as plt                                                                                                                                                                 

In [2]: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""                                                                                                                                
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: abort (core dumped)  ipython3
λ    

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80147
