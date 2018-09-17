From: "washort" <washort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Mon, 17 Sep 2018 20:14:02 +0000
Message-ID: <46765.c422154518@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#issuecomment-422154518
X-GitHub-Login: washort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
kernel: amdgpu: Unknown symbol amddrm_sched_job_recovery (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_entity_init (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_entity_do_release (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_entity_push_job (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_job_init (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_fini (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_entity_fini (err 0)
kernel: amdgpu: Unknown symbol amdto_drm_sched_fence (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_entity_set_rq (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_hw_job_reset (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_dependency_optimized (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_init (err 0)
kernel: amdgpu: Unknown symbol amddrm_sched_entity_cleanup (err 0)
```

I didn't see any references to these in the source.
