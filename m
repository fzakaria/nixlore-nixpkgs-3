From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kubernetes: kubelet cgroup stats warnings
Date: Tue, 31 Jul 2018 14:32:46 +0000
Message-ID: <44263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44263
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using the kubernetes module we can see a lot of theses warnings:

```
kubelet[1442]: E0731 14:21:02.827867    1442 summary.go:92] Failed to get system container stats for "/kubernetes.slice/kubelet.service": failed to get cgroup stats for "/kubernetes.slice/kubelet.service": failed to get container info for "/kubernetes.slice/kubelet.service": unknown container "/kubernetes.slice/kubelet.service"
```

See also: https://github.com/kubernetes/kubernetes/issues/56850

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44263
