From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notbit: Error connecting to IPC socket: No such file or directory
Date: Tue, 05 Jan 2016 17:50:05 +0000
Message-ID: <12163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12163
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After enabling the notbit daemon:

```
> notbit-keygen
Error connecting to IPC socket: No such file or directory
> notbit-sendmail 
Error connecting to IPC socket: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12163
